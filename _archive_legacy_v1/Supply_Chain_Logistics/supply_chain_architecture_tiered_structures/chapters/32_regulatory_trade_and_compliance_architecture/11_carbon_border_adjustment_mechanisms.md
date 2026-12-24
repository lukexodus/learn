## Carbon Border Adjustment Mechanisms


### Overview

Carbon Border Adjustment Mechanisms (CBAMs) impose a carbon-price-equivalent charge on imported goods to equalize the carbon cost between domestic producers subject to a carbon pricing scheme and foreign producers not subject to equivalent carbon costs. The flagship implementation is the **EU CBAM (Regulation (EU) 2023/956)**, designed to prevent "carbon leakage" — production relocating to jurisdictions with laxer carbon regulation — while the EU's domestic Emissions Trading System (ETS) free allowances are phased out. For supply chain architecture, CBAM introduces a fundamentally new data requirement: **embedded emissions per unit of imported product**, calculated at the installation level of the foreign producer, not merely origin or classification data.

### Core Mechanism

$$\text{CBAM Certificates Required} = \text{Embedded Emissions (tCO}_2\text{e)} - \text{Carbon Price Already Paid in Country of Origin}$$

The importer must purchase CBAM certificates corresponding to the embedded emissions of imported goods, priced to track the weekly average auction price of EU ETS allowances, minus any carbon price already effectively paid in the country of production (to avoid double-charging).

### Scope: Covered Sectors

The EU CBAM initially covers carbon-intensive, trade-exposed sectors most at risk of carbon leakage:

- **Cement**
- **Iron and steel**
- **Aluminium**
- **Fertilizers**
- **Hydrogen**
- **Electricity**

**Key Points**

- Coverage is defined by **CN (Combined Nomenclature) codes** listed in the regulation's annex, analogous to HTS-code-based scoping in other trade regimes, but paired with emissions-intensity data rather than origin/content data alone.
- The regulation includes a review mechanism for potential expansion to additional sectors (e.g., downstream products, organic chemicals, polymers) as implementation matures.

### Implementation Phases

```mermaid
flowchart TD
    A[Transitional Period] --> B[Reporting-Only Obligation]
    B --> C[Quarterly CBAM Reports: Embedded Emissions Declared, No Payment]
    C --> D[Definitive Period Begins]
    D --> E[CBAM Certificate Purchase Obligation Activated]
    E --> F[Parallel Phase-Out of Free EU ETS Allowances for Domestic Producers]
    F --> G[Annual CBAM Declaration + Certificate Surrender]
    G --> H[Verification by Accredited Verifier]
```

**[Unverified]** Exact phase transition dates, the free-allowance phase-out schedule, and any scope/threshold adjustments (including simplification measures introduced after original adoption, such as a de minimis mass threshold for small importers) have been subject to revision since the regulation's initial text; current implementation timelines and thresholds should be verified against the latest European Commission implementing guidance rather than the 2023 baseline text alone.

### Embedded Emissions Calculation

Embedded emissions must be calculated using an **installation-specific, product-level** methodology, following a defined hierarchy of data sources:

1. **Actual/specific values** — installation-specific monitored emissions data from the foreign producer (preferred method).
2. **Default values** — Commission-published default emissions factors, used when actual installation data is unavailable, typically set conservatively (higher than average actual emissions) to incentivize genuine data disclosure.

$$\text{Embedded Emissions per Unit} = \frac{\text{Direct Emissions} + \text{Indirect Emissions (electricity)}}{\text{Production Quantity}}$$

- **Direct emissions** — from the production process itself (combustion, chemical reactions at the installation).
- **Indirect emissions** — from electricity consumed during production, calculated using either actual grid emissions factors or default values for the country/region.

**Key Points**

- Complex goods (e.g., steel products incorporating upstream precursor materials) require **cumulative embedded emissions** calculation, aggregating emissions from precursor production steps into the final product's declared value — architecturally similar to BOM-level cost rollup, but for carbon rather than currency.

### Data Model for CBAM-Aware Supply Chain Systems

```typescript
interface CbamGood {
  cnCode: string; // Combined Nomenclature classification
  sector: 'CEMENT' | 'IRON_STEEL' | 'ALUMINIUM' | 'FERTILIZERS' | 'HYDROGEN' | 'ELECTRICITY';
  installationId: string; // foreign producing installation, not just supplier company
  productionQuantity: number;
  productionUnit: 'TONNE' | 'MWH';
}

interface EmbeddedEmissionsRecord {
  cbamGoodId: string;
  installationId: string;
  dataSource: 'ACTUAL_MONITORED' | 'DEFAULT_VALUE';
  directEmissions: number; // tCO2e
  indirectEmissions: number; // tCO2e, from electricity
  precursorEmissions?: PrecursorEmissionInput[]; // cumulative rollup for complex goods
  totalEmbeddedEmissions: number; // tCO2e per declared unit
  verifierAccreditationId?: string;
  reportingPeriod: string;
}

interface PrecursorEmissionInput {
  precursorMaterial: string;
  precursorCnCode: string;
  quantityConsumedPerUnit: number;
  embeddedEmissionsPerUnitPrecursor: number;
}

interface CarbonPriceCredit {
  countryOfOrigin: string;
  carbonPriceScheme: string; // e.g., name of origin country's domestic carbon tax/ETS
  pricePaidPerTonneCo2e: number;
  eligibleForDeduction: boolean;
}

interface CbamDeclaration {
  declarationId: string;
  importerId: string;
  reportingYear: string;
  goodsDeclared: CbamGood[];
  totalEmbeddedEmissions: number;
  certificatesRequired: number;
  certificatesSurrendered: number;
  verificationStatus: 'PENDING' | 'VERIFIED' | 'DISCREPANCY_FLAGGED';
}
```

### Verification Requirements

Embedded emissions declarations (particularly those using actual/specific values rather than defaults) must be verified by an **accredited independent verifier**, following principles analogous to EU ETS Monitoring, Reporting and Verification (MRV) rules. This creates an audit-trail requirement distinct from most other trade compliance regimes covered in this chapter, which rely on documentary/contractual evidence rather than third-party technical emissions verification.

### Supply Chain Architecture Implications

**Key Points**

- CBAM requires supply chain systems to model data at the **foreign production installation level**, a granularity below "supplier company" that most ERP/procurement master data does not natively capture — analogous to EUDR's plot-level requirement but for an entirely different data type (emissions, not geolocation).
- **Cumulative/rollup emissions calculation** for complex manufactured goods requires BOM-aware emissions tracing through precursor materials — architecturally, this resembles landed-cost rollup calculations in ERP costing modules, but propagating a carbon-intensity value instead of a currency value through the bill of materials.
- **[Inference]** Because default emissions values are set conservatively high to incentivize disclosure, foreign producers with genuinely low-emissions processes face a structural cost disadvantage if they cannot or will not share installation-specific data — creating a commercial incentive for supply chain systems to actively solicit actual emissions data from producers rather than defaulting to Commission fallback values.
- Interacts with, but is legally distinct from, corporate carbon accounting frameworks (e.g., GHG Protocol Scope 3 reporting) — CBAM embedded emissions calculations follow the regulation's own prescribed methodology and are not automatically interchangeable with a company's voluntary Scope 3 inventory figures, though the underlying activity data can often be shared between the two.

### Practical Example

A manufacturer imports steel components into the EU for further assembly:

1. `CbamGood` created for the steel import, CN code mapped to the iron/steel sector scope.
2. Foreign producer's installation is queried for actual monitored emissions data; producer provides installation-specific `EmbeddedEmissionsRecord` with both direct (blast furnace combustion) and indirect (grid electricity) components.
3. The steel product incorporates an upstream precursor (iron ore pellets) with its own embedded emissions value — `PrecursorEmissionInput` captures this and rolls it into `totalEmbeddedEmissions` via cumulative calculation.
4. `CarbonPriceCredit` checked against the producer's country of origin — a domestic carbon tax was paid, so the deductible amount reduces the net CBAM certificate obligation.
5. Data verified by an accredited verifier; the quarterly/annual `CbamDeclaration` is filed, certificates purchased and surrendered corresponding to net embedded emissions above the origin-country carbon price already paid.

### Next Steps

- **EU ETS Free Allowance Phase-Out Schedule and Domestic-vs-Import Cost Parity Modeling**
- **Installation-Level Emissions MRV (Monitoring, Reporting, Verification) Standards**
- **BOM-Based Cumulative Emissions Rollup Architecture for Complex Manufactured Goods**
- **CBAM vs GHG Protocol Scope 3: Methodological Reconciliation**
- **Sectoral Expansion Risk: Preparing Supply Chains for Downstream Product Scope Growth**
- **Carbon Price Equivalence Determination for Non-EU Domestic Carbon Pricing Schemes**