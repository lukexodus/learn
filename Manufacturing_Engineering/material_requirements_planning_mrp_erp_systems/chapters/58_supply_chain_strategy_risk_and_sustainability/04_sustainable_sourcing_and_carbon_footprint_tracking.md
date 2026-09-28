## Sustainable Sourcing and Carbon Footprint Tracking


### Conceptual Foundations

Sustainable sourcing is the practice of procuring materials, components, and services in ways that account for environmental, social, and governance (ESG) impacts across the supply base, not solely unit cost and lead time. Carbon footprint tracking within MRP/ERP systems refers to the systematic capture, calculation, and reporting of greenhouse gas (GHG) emissions associated with procurement, production, and logistics transactions as they flow through the same records used for material planning.

These two disciplines intersect directly with MRP because every planned order, purchase order, and work order already carries the transactional data (quantities, vendors, routings, transport legs) needed to derive emissions estimates. Rather than being a bolt-on sustainability initiative, mature implementations embed carbon and sourcing-risk attributes as first-class fields on the same master data objects MRP already consumes: items, BOMs, vendors, and routings.

### GHG Protocol Scope Classification

Carbon accounting in a supply chain context is standardized around the GHG Protocol Corporate Value Chain (Scope 3) Standard, which most MRP-driven emissions live within.

**Key Points**

- **Scope 1**: Direct emissions from owned or controlled sources (e.g., natural gas combustion in an owned plant's furnace).
- **Scope 2**: Indirect emissions from purchased electricity, steam, heating, and cooling consumed by owned facilities.
- **Scope 3**: All other indirect emissions occurring in the value chain, split into 15 categories. For MRP/ERP purposes, the most relevant are:
  - Category 1 — Purchased goods and services (raw materials, components)
  - Category 4 — Upstream transportation and distribution (inbound freight)
  - Category 9 — Downstream transportation and distribution (outbound freight)
  - Category 11 — Use of sold products [Inference — relevant primarily for energy-consuming finished goods, not universally applicable]

Most of the emissions volume attributable to a manufacturer's MRP transactions — purchased raw materials and inbound logistics — falls under Scope 3 Category 1 and 4, which is precisely why supplier-level emissions data quality is the central technical challenge of this domain.

### Data Model Extensions to Standard MRP/ERP Master Data

To support carbon tracking, the standard MRP master data objects require additive attributes rather than a parallel system.

**Item Master Extensions**

| Field | Type | Purpose |
| --- | --- | --- |
| `emission_factor_id` | FK | Links item to a factor record (kg CO2e per unit) |
| `emission_factor_source` | Enum | `SUPPLIER_PRIMARY`, `INDUSTRY_AVERAGE`, `SPEND_BASED` |
| `material_certification` | Array | e.g., FSC, Fairtrade, Recycled Content % |
| `embodied_carbon_kg_co2e` | Decimal | Cradle-to-gate value per unit of measure |

**Vendor Master Extensions**

| Field | Type | Purpose |
| --- | --- | --- |
| `esg_risk_score` | Decimal | Composite score, typically 0–100 |
| `carbon_disclosure_status` | Enum | `CDP_DISCLOSED`, `SELF_REPORTED`, `NONE` |
| `country_risk_flag` | Enum | Derived from human-rights/environmental risk indices |
| `scope1_2_intensity` | Decimal | kg CO2e per unit revenue, where disclosed |

**BOM/Routing Extensions**

- Each BOM line inherits the child item's embodied carbon, rolling up multiplicatively by quantity-per to produce a cradle-to-gate carbon BOM.
- Each routing operation carries an `energy_intensity_kwh` and a `grid_emission_factor` (region-dependent) to compute Scope 1/2 manufacturing carbon.

### Emission Calculation Methodologies

Three calculation tiers are used, in increasing order of accuracy and data burden:

1. **Spend-based method**: Emissions = Spend ($) × Environmentally-Extended Input-Output (EEIO) factor for the relevant industry sector. Fast to implement using existing AP/PO data, but coarse — [Inference] accuracy is generally considered low because it assumes emissions intensity is uniform across a spend category regardless of actual supplier efficiency.
2. **Average-data method**: Emissions = Activity quantity (kg, units, tonne-km) × industry-average emission factor (e.g., from ecoinvent, DEFRA, or EPA databases).
3. **Supplier-specific method**: Emissions = Activity quantity × supplier-disclosed, product-specific emission factor (often via a Product Carbon Footprint / PCF document, or Catena-X/PACT-conformant data exchange).

A representative calculation for inbound freight (Category 4):

$$E_{transport} = \sum_{i=1}^{n} (m_i \times d_i \times ef_i)$$

Where $m_i$ is mass in tonnes for shipment $i$, $d_i$ is distance in km, and $ef_i$ is the mode-specific emission factor (kg CO2e per tonne-km), which varies by transport mode.

**Example**

A purchase order for 2,000 kg of steel components shipped 1,200 km by truck, with a road-freight factor of 0.062 kg CO2e per tonne-km:

$$E = 2 \times 1200 \times 0.062 = 148.8 \text{ kg CO2e}$$

This calculation is triggered at goods-receipt posting in the ERP, using the freight terms and actual carrier/mode captured on the shipment document rather than a planning-stage estimate, since actual routing can differ from the planned routing.

### System Architecture Pattern

===MERMAID_DIAGRAM===

flowchart TD

A[Item Master] -->|embedded emission factor| D[Carbon Calculation Engine]

B[Vendor Master] -->|ESG score, disclosure status| D

C[Purchase Order / Goods Receipt] -->|quantity, mode, distance| D

E[BOM / Routing] -->|energy intensity, grid factor| D

D --> F[Emissions Ledger]

F --> G[Scope 3 Category Aggregation]

F --> H[Supplier Scorecard]

G --> I[Sustainability Reporting / CSRD, GHG Protocol Disclosure]

H --> J[Sourcing Decision Support in MRP Planning Run]



```
**Emissions Ledger** functions analogously to a financial sub-ledger: every material movement, purchase, and production confirmation posts a corresponding carbon entry, enabling audit trails and period-close reconciliation the same way cost accounting does.

### Sourcing Decision Integration with MRP Logic

Standard MRP net-requirements logic selects sourcing based on lead time, cost, and lot-sizing rules. Carbon-aware extensions introduce an additional weighted constraint into supplier/source selection during the planning run:

**Key Points**
- **Dual-sourcing carbon trade-off**: When multiple approved vendors exist for an item, the system can rank sourcing options using a composite score combining unit cost, lead time, and carbon-per-unit, rather than cost alone.
- **Carbon budget constraints**: Some implementations allow a maximum allowable emissions threshold per planning period, analogous to a capacity constraint, which the MRP engine treats as a soft constraint during supplier allocation. [Speculation] This is not yet standardized across major ERP vendors and is typically implemented via custom logic or bolt-on sustainability modules rather than native MRP fields.
- **Mode substitution**: Recommending sea or rail freight over air freight where lead time tolerance allows, since air freight emission factors are typically an order of magnitude higher per tonne-km than sea freight.

### Standards, Frameworks, and Disclosure Regimes

| Framework | Scope | Relevance |
|---|---|---|
| GHG Protocol Corporate Standard | Scope 1/2/3 methodology | Foundational calculation framework |
| ISO 14064-1 | GHG quantification and reporting at organizational level | International standard, often used alongside GHG Protocol |
| CSRD (Corporate Sustainability Reporting Directive) | EU mandatory disclosure | Requires Scope 3 reporting for large EU-linked entities |
| PACT (Partnership for Carbon Transparency) / Catena-X | Data exchange standard | Enables machine-readable, supplier-specific Product Carbon Footprint exchange between ERP systems |
| CBAM (Carbon Border Adjustment Mechanism) | EU import carbon tariff | Directly affects landed-cost calculations for imported goods with embedded carbon above benchmarks |

The PACT Pathfinder Framework is particularly significant for MRP/ERP architecture because it defines an API specification for exchanging primary (supplier-specific) emissions data between trading partners' systems, which is the technical mechanism that allows a buyer's ERP to move from average-data to supplier-specific calculation methods without manual data collection.

### Data Quality and Governance Challenges

- **Primary data coverage gaps**: [Unverified — figure varies significantly by industry and region] A large proportion of suppliers, particularly SMEs in multi-tier supply chains, do not yet disclose product-specific carbon data, forcing continued reliance on industry-average factors for a substantial share of Scope 3 Category 1 spend.
- **Double counting risk**: Emissions attributed to a component supplier's output may also be counted in a Tier-1 assembler's Scope 3 inbound figure; governance rules must define which entity reports what, typically per GHG Protocol's "no double counting within a scope boundary" principle, though double counting across different companies' Scope 3 reports is explicitly permitted under the standard.
- **Factor staleness**: Emission factor databases are updated periodically (often annually); ERP systems require versioning on `emission_factor_id` records so historical transactions remain auditable against the factor version active at time of posting, rather than being silently recalculated when factors update.
- **Unit of measure normalization**: Emission factors are published in inconsistent bases (per kg, per unit, per \$ spend, per tonne-km); the calculation engine requires a normalization layer to convert item UoM to the factor's native basis before multiplication.

### Supplier Risk Scoring Model

A composite ESG/sourcing risk score commonly blends multiple weighted inputs:

$$R_{vendor} = w_1 C_{carbon} + w_2 C_{compliance} + w_3 C_{geographic} + w_4 C_{disclosure}$$

Where each $C$ term is normalized to a 0–1 scale and weights $w_i$ sum to 1, reflecting organizational priorities (e.g., a company under CSRD obligation may weight $w_4$, disclosure completeness, more heavily to close reporting gaps).

**Output**
This composite score typically surfaces on a vendor scorecard alongside traditional OTIF (on-time-in-full) and quality metrics, and can gate approved-vendor-list status or trigger mandatory secondary sourcing for high-risk vendors during MRP source list evaluation.

### Illustrative Reporting Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
  <text x="20" y="25" font-size="14" font-weight="bold">Scope 3 Emissions by Category (svg_diagram)</text>
  <rect x="20" y="50" width="300" height="30" fill="#4a7c59" />
  <text x="330" y="70" font-size="12">Cat 1 – Purchased Goods (58%)</text>
  <rect x="20" y="90" width="120" height="30" fill="#6b9080" />
  <text x="150" y="110" font-size="12">Cat 4 – Upstream Transport (23%)</text>
  <rect x="20" y="130" width="70" height="30" fill="#a4c3a2" />
  <text x="100" y="150" font-size="12">Cat 9 – Downstream Transport (13%)</text>
  <rect x="20" y="170" width="30" height="30" fill="#cce3de" />
  <text x="60" y="190" font-size="12">Other Categories (6%)</text>
  <line x1="20" y1="220" x2="600" y2="220" stroke="#333" stroke-width="1" />
  <text x="20" y="240" font-size="11" font-style="italic">Illustrative distribution only — actual category weighting varies by industry and vertical integration [Inference]</text>
</svg>

### Implementation Considerations

**Key Points**
- Introduce carbon fields as non-blocking, additive attributes first; do not gate purchase order approval on carbon data completeness during initial rollout, since supplier disclosure maturity is typically low at project start.
- Stage the emission factor source in tiers (spend-based → average-data → supplier-specific) as supplier data quality improves, rather than waiting for full primary-data coverage before going live.
- Version all emission factors and retain the factor snapshot on each posted transaction for audit defensibility under emerging disclosure regulation.
- Where feasible, adopt the PACT data exchange specification for supplier PCF ingestion to avoid proprietary point-to-point integrations with each supplier's sustainability platform.

**Related Topics**
- GHG Protocol Scope 3 Category Deep Dive and Category-Specific Calculation Methods
- Supplier Relationship Management (SRM) and ESG Scorecarding
- Landed Cost Calculation and CBAM Tariff Integration
- Multi-Tier Supply Chain Traceability and Blockchain-Based Provenance
- Circular Economy Principles in BOM Design (Design for Disassembly, Recycled Content Tracking)
- Life Cycle Assessment (LCA) Methodology and Cradle-to-Gate vs. Cradle-to-Grave Boundaries


```