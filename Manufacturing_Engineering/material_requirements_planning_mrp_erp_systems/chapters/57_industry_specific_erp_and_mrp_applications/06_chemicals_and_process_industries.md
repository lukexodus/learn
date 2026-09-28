## Chemicals and Process Industries


### Conceptual Foundations

Chemicals and Process Industries ERP/MRP shares process-manufacturing structure with pharmaceuticals and F&B — formula/recipe-based production rather than discrete assembly — but is distinguished by **continuous and batch process production modes operating at industrial scale**, **hazardous material handling and regulatory compliance** (safety, environmental, and transport regulation distinct from food/drug frameworks), **specific gravity and unit-of-measure conversion complexity**, and **by-product/co-product economics** often more central to overall plant profitability than in F&B. Where F&B process manufacturing centers on perishability and food safety, chemical process manufacturing centers on **process safety management**, **environmental compliance**, and **complex multi-stage reaction/separation processes** that frequently operate continuously rather than in discrete batches.

### Continuous vs. Batch Process Manufacturing

Chemical/process industries span a spectrum of production modes that require different MRP/production planning treatment:

| Mode | Characteristics | Planning Approach |
| --- | --- | --- |
| **Continuous process** | Uninterrupted flow production (e.g., petrochemical refining, bulk commodity chemicals) — the plant runs continuously, with product output measured as a rate rather than discrete batches | Planning focuses on throughput rate, campaign scheduling for product changeovers, and feedstock supply continuity rather than discrete order-by-order MRP |
| **Batch process** | Discrete production runs of defined quantity (e.g., specialty chemicals, formulated products) | Closer to pharma/F&B batch MRP logic — formula-based orders with defined batch sizes and yield |
| **Campaign production** | A hybrid pattern where continuous or semi-continuous equipment is dedicated to producing one product for an extended "campaign" period before changing over to another product | Requires campaign scheduling logic optimizing changeover frequency/cost against inventory carrying cost — since changeovers on continuous equipment are often costly and time-consuming (equipment cleaning, quality stabilization at process restart) |

```mermaid
flowchart LR
    FEED[Continuous Feedstock Supply] --> REACT[Continuous Reactor/Process]
    REACT --> SEP[Separation/Purification]
    SEP --> OUT1[Product Stream A]
    SEP --> OUT2[Product Stream B - Co-Product]
    SEP --> OUT3[Waste/Recycle Stream]
    CAMPAIGN[Campaign Schedule] -.->|Determines Product Mix Over Time| REACT
```

### Unit of Measure and Specific Gravity Conversion Complexity

Chemical process industries frequently require ERP/MRP to handle **multi-dimensional unit-of-measure conversion** more extensively than discrete manufacturing or even most other process industries, because materials are bought, produced, stored, and sold in varying units (weight, volume, moles) that require accurate conversion, often dependent on temperature and concentration:

- **Weight-to-volume conversion via specific gravity/density**: A liquid chemical purchased by weight but consumed or measured by volume (or vice versa) requires accurate, often temperature-adjusted, density conversion factors maintained at the item level — an inaccurate conversion factor directly produces inaccurate MRP netting and inventory valuation
- **Concentration-adjusted quantity calculations**: Materials specified at a nominal concentration (e.g., "70% solution") require formula and inventory logic to calculate the effective quantity of active ingredient versus diluent, relevant both for formula netting (how much active material is actually available from a given quantity of solution on hand) and for regulatory reporting (hazardous material quantity thresholds often apply to the active substance, not gross solution volume)
- **Temperature and pressure-dependent volume**: For gases and some liquids, volume varies meaningfully with temperature and pressure, requiring standardized reference conditions (e.g., standard temperature and pressure) for consistent inventory and transaction recording across varying storage/handling conditions

### Process Safety Management and Hazardous Material Compliance

Chemical manufacturing is subject to **process safety management (PSM)** regulatory frameworks (in the US, OSHA's PSM standard for highly hazardous chemicals; broadly analogous frameworks such as the EU's Seveso Directive elsewhere) distinct from the food-safety or pharma-GMP frameworks discussed in other sectors, focused specifically on preventing catastrophic release of hazardous chemicals rather than product quality/safety to the end consumer.

ERP-relevant implications:

- **Hazardous material master data classification**: Item master data must carry hazard classification attributes (flammability, reactivity, toxicity classifications, often per globally harmonized systems such as GHS — the Globally Harmonized System of Classification and Labelling of Chemicals) that drive downstream handling, storage segregation, and transport requirements
- **Storage segregation constraints**: Inventory/warehouse management logic must enforce storage segregation rules (certain hazard classes cannot be stored together due to reaction/fire risk) — a physical placement constraint beyond standard warehouse slotting optimization
- **Regulatory threshold tracking**: Many regulations impose reporting or additional control obligations once on-site quantities of specific hazardous substances exceed defined thresholds — requiring the ERP to track aggregate on-hand hazardous material quantities against regulatory thresholds, potentially across multiple storage locations, to flag when a threshold is approached or exceeded
- **Safety Data Sheet (SDS) management**: Master data must maintain linkage to current, regulator-compliant Safety Data Sheets for hazardous materials, ensuring the correct current SDS version is available/referenced wherever the material is handled

```mermaid
flowchart TB
    ITEM[Item Master - Chemical] --> HAZARD[Hazard Classification - GHS]
    HAZARD --> STORAGE[Storage Segregation Rules]
    HAZARD --> THRESHOLD[Regulatory Quantity Threshold Tracking]
    HAZARD --> SDS[Safety Data Sheet Linkage]
    THRESHOLD --> AGGREGATE[Aggregate On-Hand Across Locations]
    AGGREGATE --> ALERT{Exceeds Regulatory Threshold?}
    ALERT -- Yes --> COMPLIANCE[Trigger Regulatory Reporting/Control Obligation]
```

### Environmental Compliance and Emissions Tracking

Beyond process safety, chemical manufacturing is typically subject to environmental regulation governing emissions, effluent discharge, and waste generation, requiring ERP/production system integration with environmental monitoring:

- **Emissions and effluent data capture tied to production activity**: Regulatory reporting often requires emissions/discharge data attributable to specific production processes or time periods, requiring integration between production execution data and environmental monitoring systems — conceptually connecting to the broader sustainability/ESG reporting patterns, but with chemical-industry-specific regulatory frameworks (air permits, water discharge permits) layered on top of general ESG disclosure
- **Waste stream classification and disposal tracking**: Hazardous waste generated during production must be classified, tracked, and its disposal documented according to regulatory chain-of-custody requirements (e.g., in the US, RCRA hazardous waste manifesting) — requiring the ERP or adjacent environmental management system to maintain waste generation records linked to production activity and disposal vendor documentation

### Formula/Recipe Management and Reaction Yield

Chemical process formula management shares structural similarity with pharma and F&B batch/recipe management but with process-industry-specific characteristics:

- **Reaction stoichiometry-based formulas**: Chemical reaction-based formulas may be defined by reaction stoichiometry (molar ratios of reactants) rather than simple weight-percentage recipes, requiring formula management logic capable of molar-to-mass conversion using molecular weight data
- **Catalyst and process aid handling**: Materials that facilitate a reaction without being consumed proportionally into the final product (catalysts, process aids) require distinct BOM/formula treatment — consumed at a different rate than stoichiometric reactants, sometimes recovered and reused, requiring specialized inventory and costing logic
- **Multi-stage reaction/separation sequences**: Complex chemical processes often involve multiple sequential reaction and separation steps, each potentially with its own yield loss and co-product generation, requiring multi-level process routing structures more elaborate than single-step batch formulas typical of simpler F&B processes

### Key Points

- Chemical/process industry MRP must accommodate a spectrum from continuous flow production (rate-based, campaign-scheduled) to discrete batch production, each requiring different planning logic within potentially the same ERP instance.
- Unit-of-measure conversion complexity — specific gravity/density conversion, concentration-adjusted quantities, temperature/pressure-dependent volumes — is more extensive and consequential to planning accuracy in this sector than in most other manufacturing domains.
- Process Safety Management and hazardous material regulatory frameworks (distinct from food/pharma safety frameworks) require ERP master data to carry hazard classification driving storage segregation, regulatory threshold tracking, and Safety Data Sheet linkage.
- Environmental compliance (emissions, effluent, hazardous waste tracking) requires production-activity-linked environmental data capture, connecting to broader ESG reporting patterns but governed by chemical-industry-specific permit and waste-manifest regulatory frameworks.
- Reaction stoichiometry-based formula management, catalyst/process-aid handling, and multi-stage reaction/separation routing structures extend formula/recipe management beyond the simpler weight-percentage recipe patterns typical of F&B.
- Campaign scheduling — optimizing changeover frequency against inventory carrying cost on continuous/semi-continuous equipment — is a planning discipline largely unique to this sector's continuous production mode.

### Sector-Specific Challenges

- **Co-product economics centrality**: In many chemical processes, co-products are not incidental but central to overall plant economics (a single feedstock stream may be deliberately processed to maximize combined value across multiple co-product outputs) — requiring joint cost allocation and product-mix optimization logic that is more central to core planning decisions than in sectors where co-products are a secondary consideration.
- **Feedstock price volatility**: Many chemical processes rely on commodity feedstocks (petrochemical derivatives, natural gas) subject to significant price volatility, requiring MRP and procurement planning to incorporate price-risk considerations alongside availability planning in ways less pronounced in sectors with more price-stable input materials.
- **Capital-intensive campaign changeover decisions**: Given the cost and downtime associated with changeovers on continuous/semi-continuous equipment, campaign scheduling decisions often involve significant trade-offs between production efficiency and inventory/service-level flexibility, requiring closer integration between MRP demand signals and production scheduling than simpler discrete-order-driven planning.
- **Multi-regulatory compliance layering**: [Inference] Chemical manufacturers frequently operate under multiple overlapping regulatory regimes simultaneously (process safety, environmental, transport/hazmat, and in some cases product-specific regulation such as agricultural chemical or industrial chemical registration requirements), requiring ERP compliance data architecture to support multiple regulatory data models concurrently, though the specific combination and complexity varies substantially by sub-sector and product portfolio.

### Related Topics

- Campaign scheduling optimization for continuous/semi-continuous process equipment
- GHS hazard classification and Safety Data Sheet management systems
- Joint cost allocation and product-mix optimization for co-product processes
- Reaction stoichiometry-based formula/recipe management
- Environmental permit compliance and hazardous waste manifest tracking
- Feedstock price risk management integration with procurement planning